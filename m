Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335409;
	b=TIOQ60PO2alot4cGnuBuRogrHgNKQm539W+5nAMOb/p8WiPiAvfevHPdMLNqJlitXA/O
	 mzMYGEOzmYGT9FFnL/L268Xv+EbwD8JmYCVBi1Unmd4JIFZThS+hkSBP5Ll/IxYMGSevi
	 yAhRXHY2Jly7b5zgJOzbzW0IsQrnGaPd+UidTv28fB1La+1RWTPownuyO8QK4luk/cyJG
	 IFaxEmgOMyKn8qeSks6kEXenkvwPioE69Lm0Lk4IpDXJK+vp7Z8eXRs1hwtSTX6cnO05V
	 I4fgQK4iaHnHQaxnGyelKAMjIpAFtwNIenL7bQn99f6iDsO7pKExog9FYXLdElAB/VA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335409;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SharedMailbox-RoutingAgent-Processed:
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
	bh=3oJmMQb+WY1D4VCtYyHjamMXsSat/l5HTrRNwD8AALk=;
	b=GGqbdtgYTRUxrDQzelRAtNh/Zlz220O6PaLoCV6wYBdSFxA75HDkkkerXAcVJtFb/TGK
	 JTOdqzqVi8Wab2OJNwtZNTXH4olSvoiri/Yem1Q3yI/7QNUNPlEqx0+AMDH77CRbLvH/Y
	 yYVwxt8HAFgdQayoh2kTcRWBjFNWMhHxhHpnMqaTmWiBG3y4NIQ3Zqtk6SEFcWdneZrDL
	 +2Ae87olED2PC7zdXtLC4+wwicJ45HycklAAKaw/oaW/zCqIntUCdgw4L+6BIBf66puEo
	 iDivfFwnGzWWpmJUjeOK0aDTtFWMkhFGMfZ1ZZmbnnRDYw4M/q4+FH1R8/TKAzBurCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Rm9cFXup;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.18
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013018.outbound.protection.outlook.com [40.107.159.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67058606A31F;
	Tue, 15 Dec 2026 11:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67058606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Rm9cFXup
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dS+d4EIZcOQ5QvNyY3MDbq+0ZTN7pAw7VOY4ooHVw/xZMrugQ64qP220KLfROeF9MnB2jwggJHdguDKuPaidWGQuyEPuNiHKAwwyuOT/ylcioWOcgs0raJmFHUbhBRepXxhItJV9DOXVpmI8oG7ccNDlxZKvy+cLKrtuapr5jbvkIdlEAzCW8ZX2Po15b1JCpKN47XKTX9FJC0WWpFnO3FXyT/CdiZxMKZc8r2pud0kDk3a/5+TtBQ4jxyFu2fqew8FquS1wZUxAsZtN2/eVH7x2PEtbBLdphLN350MjhAgSPZKufNwf8kjPlrKZY7ch9wQFLVpQGmSYhs++glXXWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3oJmMQb+WY1D4VCtYyHjamMXsSat/l5HTrRNwD8AALk=;
 b=euWN7epAkyh5Bj3d28qSEeYiffC73X2cxPycxJqKVUBbYqhB3wDPhw32xez5QFHKAJdTX/gRtIhp+YwZ1cheDudhnmvsEDci73ZRMGm/GRHHFJsj1aBDXRE4l4+2316tE1akavOFkDT6rjwxhoGwHIpmjfda0NmeVce77d9le+/2wlBDj9QPVIEtF52j0l8D1hctxub9DA49USJhiXVO6bkEc328/bXscR+OjPlPn7jxAKFSDDLLEKN9hqc7rmfD+FSCvmyjDkM/k/8BRuwkNonolv204BsMTtxyHmDdLMjVpTBZKfCw2WDNdz8gTG8VlG6XkTy1vfjXZF0SQIWbPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3oJmMQb+WY1D4VCtYyHjamMXsSat/l5HTrRNwD8AALk=;
 b=Rm9cFXup3dXCpWy/eTSZ0ip75o5BAu4wuLkcMSEDV5EQ1m8mJ0NvOU4kIfFB8HdnhPgxjggUgY5z8M1mqVfsJwTBvfkoASIRskF801UWRvohEl8xq9SMRNu9IiRq9NZWNgsPtsXI5JYbhry1F5VpVEBpkd5KrrpjUpq/5QWUIfzjBmEOlArlJH7AfGe5cUTx1HLcQWXdkEhJUOE4A7WtJe7jXpCL4CZd0XFujxNhmcqWBkth39Is9bUAQ7FLC6G2Qeu7ScHKXzpBzjKCemB//ysD3ORcFgl0eG4mGzdq4/3eLNG/arFd3xOLoBd3Bl6YDk/EdkYnUp72wFuGjQ0WzQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AMBPR04MB021426.eurprd04.prod.outlook.com
 (2603:10a6:20b:78c::16) by CPJPR04MB248071.eurprd04.prod.outlook.com with
 HTTP via P2P; Tue, 15 Dec 2026 11:50:04 +0000
Received: from AMBPR04MB021426.eurprd04.prod.outlook.com
 ([fe80::1cb3:7fae:cd68:6de]) by AMBPR04MB021426.eurprd04.prod.outlook.com
 ([fe80::1cb3:7fae:cd68:6de%4]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 11:50:04 +0000
Message-ID: <9bfc4a5a-7a6b-490c-938d-ab3df7b59b5f@oss.nxp.com>
Date: Tue, 15 Dec 2026 13:50:01 +0200
User-Agent: Mozilla Thunderbird
From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
Subject: Re: [PATCH v2 3/7] irqchip: Add NXP S32N79 MRU MSI controller driver
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org,
 conor+dt@kernel.org, Frank.Li@kernel.org
References: <20261210-b4-s32n79-mru-msi-v2-0-1a6a67d990c8@oss.nxp.com>
 <20261210-b4-s32n79-mru-msi-v2-3-1a6a67d990c8@oss.nxp.com>
 <sashiko-outbox-261051@kernel.org>
Content-Language: en-GB
In-Reply-To: <sashiko-outbox-261051@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AS9PR06CA0170.eurprd06.prod.outlook.com
 (2603:10a6:20b:45c::30) To AMBPR04MB021426.eurprd04.prod.outlook.com
 (2603:10a6:20b:78c::16)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: AMBPR04MB021426:EE_|CPJPR04MB248071:EE_
X-MS-PublicTrafficType: Email
client-request-id: 66cc1c27-395c-4650-b229-fbe1c3597058
request-id: 629daa31-fb8e-4dc5-6fde-08df5aa18ebf
X-MS-Office365-Filtering-Correlation-Id: 629daa31-fb8e-4dc5-6fde-08df5aa18ebf
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|19092799006|22082099003|18002099003|10067099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261102123227099003|6133799003|56012099006|11063799006|261009223027099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	2eDZknhu0NpXoOmmpdU1qTFklKS6Jf0CzP5GsB4fJh51ehPMA+4/xwUhjx4ZikzXQez262pWgNCAf9z77VfbLl7HvzPH3dhdm/625tWQ+GeZ9+doyg+5HPpg5ELTyW174/5HgPkQXqlQe2iA1OoukmG6TbDYrMDgQqr4NJRfy/ou5UxcKk18MvlWdXsg1AxhLhTAow+cooIUKCCDfQljGHyL1h8IFlwWNf8yK0bzBOKBrJ8PXWooElFMnFfc+XpTit8fkGWl02R0d/fUTY5L/axDDwXDi6D7IiQxPZ3j2qYh2OZg3R2XZVWDLva2Dp2tznV0EOZ/ASyObE5VMMhQpaFwXkClUNNXh3tq/+fHAJeUkQuAqSkJjs33KqRSqKG87f8k4wruH3wJqML8EiKMcIbtyA+9SrRncJpRHVBdmz0aqCEWetM5yJmpoevOMHiLShcWeQxPPeCQBSu3nV90rLjIz+2Rq18sCIkiTzYPaalEmYMnGUcWBUTtg8K8Wln0Clo3qFwuqTg9YUi21COCo4isoGnEz6cc8V6YH6MPZAPKsEGjdlwOtZQf3+LoYJvXZOrcZkb/v5gXqvrU7SNjKGnyGnzRX/K63qdHNVHXeS6sWE24LRWYq+TjML527f2IyZJkZ5q0uE/QMHLh3fYRzCSW6wYgS29cA1uALCWa9v4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(19092799006)(22082099003)(18002099003)(10067099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261102123227099003)(6133799003)(56012099006)(11063799006)(261009223027099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aktYbmF0c0pJdDJIZVRtVCt5OHNlM3cvUVRTWmEyYU1DM1Q3bVNtcjJPUkJh?=
 =?utf-8?B?YS9Tc2RYSVlDZjM1VURRSm5Xb2VsWGdFeTQvY2ZiU1h5TDVwQVBpODYvOGVC?=
 =?utf-8?B?eTZuZ1RFRFI3Vmo3bytxcDlWNmFVb2VEM01uVXI3Z0xmVjRwci9SazBMTzdO?=
 =?utf-8?B?NkxHQUFGZVUrOXU3Yjl3NkNBdklrSjlhd09sbjYvWFdoRk1OYlVBb2tqbE5G?=
 =?utf-8?B?eVdraFhJR25sZ3k4KzBxYnF3THlZclNsM3RRT2kzb3B2UUc3dmQ1N1BxU0h3?=
 =?utf-8?B?Sjl2TW81MjJZdkw1dW91djdhSEVXVDhDQ3NVSEtqQ2c0M0YySCtTNjh4Z2pu?=
 =?utf-8?B?YktlNjZLcGk2Ky9PMVpzWi9BTExxQ1ViSngxQ0tCUUNYL3VUdStDNjlhbXdL?=
 =?utf-8?B?TXd3U3pMNHpUaDQwUHZHUDdjcTBGNkNBYkMweFIyRXlFbFBlT0RRT2JpMFNz?=
 =?utf-8?B?MW9VYjllNTBlYTJLVk9mYS9FRkVJcUFGMjRIZHI4Z0xuL2FMSG1JYWxpSURu?=
 =?utf-8?B?cFpqdnZMdFNLYU51TmF5Q3haM2dIRGtVN3BGU3VGQU9pRVVDblc0RHRwYTZ1?=
 =?utf-8?B?V2xUenJuc2h6aGI0aDRPZGxhVkp4RXl6c2dkWWhxbEY4MmhhS0liZ1ZkWFRn?=
 =?utf-8?B?NlRxY2p1UXJRZURmY0dEUVYyUnBYRjVMQW13MTlZNlJnWnZ5cFFlSTFFdXdF?=
 =?utf-8?B?QVJSK2ltbElBbTIvazA4MjdmZ3NXcE9MZTBRaEJSTERmeDJiamJKcWtxaU5N?=
 =?utf-8?B?emFLZjI2MGpna00zaU5hSFEyRWw0bmtlQ2E0THNhWmlIY1hiVUVRSndxa2lw?=
 =?utf-8?B?MFNqWnloVDFVc0xrTnhqc1k2elM5MHN0V3h4U1lTcVlNL05kWCtETDJyNDl5?=
 =?utf-8?B?Y0trVlhlSFQ0eGFuMnJway81WVpzRFZTN1dWeTBwdXpxbUlmUjMzRkJLR3hY?=
 =?utf-8?B?czl0OWV2bHN5QW4vZ0d1Mi9zUUFQZ3QxanZ3VUNWTlQxS2owQUhsL3Jyc3RR?=
 =?utf-8?B?T3NqODdabXhKd3Y0QkptdXhVOE0wcmsrOXVtQVhybnpHK2djT2hNcDNFQTRq?=
 =?utf-8?B?R3F0ZGt5SGxELytEYU80ODA2aXpLcVk1b21hTUkzckhCNDRyRkZ5Mk1WYjE0?=
 =?utf-8?B?ckVOclVQSXNRK3hXQWFXaU5yR055VUpmd0p6ZTNRQ3NjTjAvSU5VMnVaYW1E?=
 =?utf-8?B?bXd5bXIrL1UxWlFIZ2k0UDJHbjBTVFR1Y1RHNXUyZHQ4ZnJQZmFDYXJacXpE?=
 =?utf-8?B?YS9DcnJVajRtRkVrSmNBYUk5VTZSUHpWQlNaZEQ3b3Z1WFEyQjI0cTlqQWJj?=
 =?utf-8?B?Zlhzd05TZmlxYUN6U3p4dGtrN1RWSmZPZjlVS0g0RkNHL1lHbmtuTEVMMU4v?=
 =?utf-8?B?Y2pYZVorVWxKYlNOYjVMQm1Gb0NDaHF6Vm5wZUVjRXp2bExYYXgwQTFGdGtH?=
 =?utf-8?B?T1lKMTB3VjJXRk5iMk10UXNKVTJEL29GSXVISDU1V242WGlSaGhLVkU2QkVV?=
 =?utf-8?B?bUFiVk5sVjhTNHdQMkJUWFJSUUtCS0JOMkUrKzR2U1c2WlpBZkxZbXRrZ00w?=
 =?utf-8?B?aVphaWVZUU4waDVwbkU5L0hha0xkMk5vRzA4V0ZOck13UnpESEp4b1pFVFd4?=
 =?utf-8?B?RnU4QmtiUXp6M3R5bkxiMUpjVkM3bEtnWkJ6Ky9XSnhFa0lRYWxpZ2tUdy9m?=
 =?utf-8?B?NXNOUjZBYnFxdUNud01mMk83blEwODVtSjFaNnpHcW12S2ppc280OWRXY3dq?=
 =?utf-8?B?dW5Tb081MHUraHIrekxKckNxSDdNRzE4RGZ2RjhtemNFU0NveGJIUzZ1VEwz?=
 =?utf-8?B?SjNpN1hKRTN5OVRKaWVQZWVPa1hieDhKdU0xTUsyYTdJRzQzTUUyWjRMNThB?=
 =?utf-8?B?Y29RSDlRZS85Qk94bHdsN1J3TlN5RzZCbVhKS1RzQm5wd0xQTHhHRVJieXYr?=
 =?utf-8?B?cmdRZUJuNFhpOE5iYnZxRjNSZ2pPc1VzR1hBck1kOFh4ZXhPWTE5S3N6V1FR?=
 =?utf-8?B?T0Q5RDVsenp5d0ZTV010Ty9LS3A4UzJsLzdxM0c4dFVEdzhDeE9URUsyM2NL?=
 =?utf-8?B?NEpFSkU4Nll0RWhUekMvakMzQ1RvUjVYLzArME5LVjN5elpTNW0rRC8vTzZD?=
 =?utf-8?B?Z1AyOU5XTzRpVXF6WjVUdWtnOS9XY0MvL2FDQjQ1dFNNelZxWjA2SXIxK0ZQ?=
 =?utf-8?B?cHF3K2FySzhDSitsQnFxdERlK1R3T05Hdk9SZWtyam8xR3B2ekxQdnduWFh6?=
 =?utf-8?B?c1UxelRZOUE3aVN2djE3TkVUdWMxdXFaaVA5Zm5HRytCN1Y4N1ZhOEpTeERF?=
 =?utf-8?B?cjRudnJCR1UxNEhxb0RiaXUycjRzV2xvSFZtV1RBc05tdVVteEJ4K0JQV25N?=
 =?utf-8?Q?p/VMz53ZkrMpP9Mc=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 629daa31-fb8e-4dc5-6fde-08df5aa18ebf
X-MS-Exchange-CrossTenant-AuthSource: AMBPR04MB021426.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 11:50:04.1751
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UrWIOK3ockmYfmzgPnVEMWFcnVZkL4axbjMYSBT1J3NHXejUDEoFBwezvJ8tNzTK9587pZ3ObG4oleIe8Qw3ng9c4cYRadxRlTlfhjRUCsQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPJPR04MB248071

On 12/10/2026 2:34 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] irqchip/mru-msi: leak of_irq_get() mappings on probe failure
> - [Medium] irqchip/mru-msi: posted status clear not flushed before
>   vector dispatch
> - [Medium] irqchip: unlocked cpumask_local_spread() in mru_msi_probe()
> --
> 
> commit 74b665bb70601a0fb86cc89acadcf4e64d71af1c
> Author: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
> 
> irqchip: Add NXP S32N79 MRU MSI controller driver
> 
> This commit adds an MSI parent irqchip driver for the NXP S32N79 Message
> Receive Unit (MRU) blocks, demultiplexing each MRU's channel interrupts
> from a chained SPI handler.
> 
>> diff --git a/drivers/irqchip/irq-mru-msi.c b/drivers/irqchip/irq-mru-msi.c
>> new file mode 100644
>> index 0000000000000..94498caabdb9a
>> --- /dev/null
>> +++ b/drivers/irqchip/irq-mru-msi.c
> 
> [ ... ]
> 
>> +static void mru_msi_handler(struct irq_desc *desc)
>> +{
> 
> [ ... ]
> 
>> +		pending = true;
>> +		generic_handle_demux_domain_irq(msi->domain,
>> +						mru_hwirq(frame, chan));
>> +	}
>> +
>> +	/*
>> +	 * The status clears are posted writes. Read back so that they reach
>> +	 * the MRU before the SPI is deactivated, otherwise the SPI is taken
>> +	 * again.
>> +	 */
>> +	if (pending)
>> +		readl(frame->base + MRU_CH_MBSTAT(0));
> 
> [Severity: Medium]
> Can the posted status clear in mru_msi_clear() race with a newly arriving
> MSI?
> 
> generic_handle_demux_domain_irq() calls mru_msi_ack() -> mru_msi_clear()
> and dispatches the vector handler (or queues remote irq_work) before the
> trailing readl() runs.
> 
> Because frame->base is mapped as Device-nGnRE on arm64, the handler can
> re-arm the endpoint and raise a new MSI before the buffered clear reaches
> the MRU.  The delayed write then clears the new MBS0 bit and drops the
> interrupt.
> 
> Reading back MRU_CH_MBSTAT(chan) inside mru_msi_clear() would flush the
> clear before dispatch as well as before chained_irq_exit(), removing the
> need for pending and the trailing readl().
> 

Agreed. In v3, mru_msi_clear() reads MBSTAT back after the clear, so the
clear reaches the MRU before the vector is handled. That also covers the
EOI, and the trailing readl() and the pending flag are gone.

> [ ... ]
> 
>> +static int mru_msi_init_frame(struct mru_msi *msi, struct mru_frame *frame,
>> +			      struct device_node *np)
>> +{
> 
> [ ... ]
> 
>> +	frame->irq = of_irq_get(np, 0);
>> +	if (frame->irq <= 0)
>> +		return dev_err_probe(dev, frame->irq ?: -ENXIO,
>> +				     "%pOF: cannot get the interrupt\n", np);
>> +
>> +	ret = of_address_to_resource(np, 0, &res);
>> +	if (ret)
>> +		return dev_err_probe(dev, ret, "%pOF: no register space\n", np);
> 
> [Severity: Medium]
> Does this leak the IRQ mapping created by of_irq_get() on probe failure?
> 
> of_irq_get() creates a non-devm mapping via irq_create_of_mapping().  If a
> later step in mru_msi_init_frame() fails, or if mru_msi_probe() fails on a
> subsequent child or in mru_msi_create_domain(), the mapped IRQ descriptors
> are never released with irq_dispose_mapping().
> 
> Registering a devm_add_action_or_reset() callback for irq_dispose_mapping()
> right after of_irq_get() would cover all error paths.
> 

Agreed. In v3 a devm action registered right after of_irq_get() disposes
the mapping, so every later error path releases it.

> [ ... ]
> 
>> +	/* The handlers use the domain, so they are installed last. */
>> +	for (i = 0; i < nframes; i++) {
>> +		struct mru_frame *frame = &msi->frames[i];
>> +		unsigned int cpu;
>> +
>> +		irq_set_chained_handler_and_data(frame->irq, mru_msi_handler,
>> +						 frame);
>> +
>> +		if (IS_ENABLED(CONFIG_SMP)) {
>> +			cpu = cpumask_local_spread(i, NUMA_NO_NODE);
>> +			ret = irq_set_affinity(frame->irq, cpumask_of(cpu));
>> +			if (ret)
>> +				dev_warn(dev, "MRU%u: cannot set the SPI affinity: %d\n",
>> +					 i, ret);
>> +		}
>> +	}
> 
> [Severity: Medium]
> Can cpumask_local_spread() and irq_set_affinity() race with CPU hotplug
> here?
> 
> devm_get_clk_from_child() can defer probe, so mru_msi_probe() can run from
> deferred_probe_work_func() while CPU hotplug is active.  Without
> cpus_read_lock(), a CPU going offline inside cpumask_local_spread() can
> leave no matching online CPU:
> 
> kworker (deferred probe)          CPU hotplug
> mru_msi_probe()
>   cpumask_local_spread(i, ...)
>     i %= num_online_cpus()
>                                   cpu_down()
>                                     set_cpu_online(x, false)
>     sched_numa_find_nth_cpu(...)
>     WARN_ON(cpu >= nr_cpu_ids)    <-- splat
>   irq_set_affinity(...)           <-- -EINVAL
> 
> When i equals the previous online count minus one, cpumask_local_spread()
> triggers WARN_ON(cpu >= nr_cpu_ids), and even if a valid CPU is returned it
> can go offline before irq_set_affinity() runs, failing with -EINVAL and
> leaving the SPI unspread.
> 
> Holding cpus_read_lock() across cpumask_local_spread() and
> irq_set_affinity() would prevent both races.
> 

Agreed. In v3 the SPIs are spread with cpus_read_lock() held, so the
online mask cannot change between cpumask_local_spread() and
irq_set_affinity().

Regards,
Ghennadi
