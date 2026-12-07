Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796657866;
	b=Aq4g21j+ZktXl9uMcJCG2mFNSSfCOxb+9xDe9ykeZVfMc4tG2oF7xAUassEOtzQM9Zhi
	 /sL6N+lnK4kdd73d2SoEaXgGRxUxbxE93v+ae8aOCLxC/riTcLxCwaKwGQsXHOMcKjEQ7
	 tyofUfG8d+Ma8pfF5ECyzaGiwAWlh81PVt660a+1ghBm86jmrtbObQtCnm1pBERg62fzH
	 QDyp5/N0qKUs7sKYo9owST/TOYgzbVdmB1gFk7NM2tJz/gTaHN8tONr7U2mV1VeUxweKp
	 D1TBS5jizSKnto0k7sKQ9EsWNWLMMG+vh9wnE09fcdS5rvd63ua1hrx8EqnL67GVCaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657866;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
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
	bh=SMNP0sfONYS7YqqGgFgFDPmfIB6rlBMcimyrW2fa84k=;
	b=ENqiOYEYSoVasbonqhdJoQ1DnZycxXJ5xdSo5iU1TdFcGu95SpvVjnNTZZAVK1N+ZMgQ
	 LOUk0vokO806eZR6AqNghh+omd7Utj49yyrixBsjNSKKJqkrhrvknzWWMnJLjZoPYQvZl
	 t+0dO0yvm7KzhqWIKsDldc75ckrWLsReEBqMd+ItfIPXvOPqJi19E8ZQh34aCJ+I3vCev
	 vIuosXqZI/55xfw0qjq9/ml7+Sj+RsTrKfhhSWEFtycIDKqFVOqfeW7KpvXgRU57bbt+l
	 Wpk7znvxxP4vdLWReFVNuvXHVqOhrgCcCqcvV78KvHmQnHJPfz7FgJC3dEDg5RSJnUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hKvZAAq0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.18
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011018.outbound.protection.outlook.com [52.101.70.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C03C4606A33D
	for <imx@lists.linux.dev>; Mon,  7 Dec 2026 15:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C03C4606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hKvZAAq0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZqeSTvIuUQrA67FpwMs/yo7Gg7q1HxqIF7tphUGk17auO4gXAVjMDwC2SNCldZtNdeAl/BLco2ZcjicHJjUxyvKN0vemnm5yqQOhZblb97oJRFbvyatMRVACgei6PT/0E5GIO0Xix3h2NFpr+JxWlZvbBWxiHm/wuQsvq0FbJYCDE1Ctfhl5H4RYA63oXJs63+kjwdVNKsKSon11N16b3ZcFPwEmTmccP1WFhAy7x6E3MxvAtO45nO3KEsK+eiLiGipojjGpCbS0ZRR2gDm3sdGsF9QdRE0gFySGsrVCpwNJubb+yrJggGtPDFkoKEgpXkDGMkOcziKCd/+poqG04A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SMNP0sfONYS7YqqGgFgFDPmfIB6rlBMcimyrW2fa84k=;
 b=YFkIDZpHAFfU1oJPZSc1mRVp8LszNIHWv+Dj2GVLW1yf3Haf1iC1TJlEEogkq3ZNd4C542ZXdZFbtdkhLHXT7Ll61svLSZbqh2HC9RtnM27wK2Naax+fYiDexV5PDu2HP1FWmsQ6cwO4mnEIPsxT0sKuuHJBYu+9DEg57wNfHl5pv4nUXiTIsC6YZSSYRAJAHtlJa2XfAHz1qaeWsXX3n3pn9Me599gb5ILx+QbbwLzidHrizTTCI0KN/SjVn5N49mjvokiSrVLiP/SVpEZVkm94cLz8S19kbeOQTvWBE08ICw1uJhWIXrv7V+5vpJ/pjTlhtaSnED6cUieEakLjUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SMNP0sfONYS7YqqGgFgFDPmfIB6rlBMcimyrW2fa84k=;
 b=hKvZAAq0e4Kz5Kk61VeEQfJT1vRhUE7FSRM49d9l/qEn57QlSf3LMhITGsc72QIYbh+c6OIJB+d2OVXymFOCy6GY3vgZar7Du5urK+g8GGmn4fqXriwq2Br1YEd94BPpcA6G9WmFJgE7XuDd5k6GFG4bb8GHjj/Ui7GsJdtMHqxdQslJa/wMnfWQtnqa5BeamHceDoc2aBJzDRWJzkmff6x2o+6RlAEq3GqegBuzv60trAhe9tCRO67B0pVOTGSqOA1snU2sWZdTtAzHFB0ubTwoKNstnrR4PJZDbpMFpe6+LKwgCmwulp2wceYHdKCwkljxAd7KKUc+BKJTZ/I82g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB10974.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 15:37:40 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 15:37:40 +0000
Date: Mon, 7 Dec 2026 09:37:32 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Roland Hieber <rhi@pengutronix.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Richard Cochran <richardcochran@gmail.com>,
	devicetree@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>
Subject: Re: [PATCH 2/2] ARM: dts: imx6qdl-icore: support SoMs with < 2 GiB
 of RAM
Message-ID: <axbSvH-8QCCJWLwY@SMW015318>
References: <20261207-dts-imx6qdl-icore-v1-0-60c8aebe9891@pengutronix.de>
 <20261207-dts-imx6qdl-icore-v1-2-60c8aebe9891@pengutronix.de>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-dts-imx6qdl-icore-v1-2-60c8aebe9891@pengutronix.de>
X-ClientProxiedBy: CPBP307CA0004.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::13) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: imx@lists.linux.dev
List-Id: <imx.lists.linux.dev>
List-Post: <mailto:imx@lists.linux.dev>
List-Help: <mailto:imx+help@lists.linux.dev>
List-Subscribe: <mailto:imx+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:imx+unsubscribe@lists.linux.dev>
List-Owner: <mailto:imx+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB10974:EE_
X-MS-PublicTrafficType: Email
client-request-id: e0356cc4-691c-427b-ad94-084081e5ad9f
request-id: 3440a907-c173-4082-89d0-08df54780752
X-MS-Office365-Filtering-Correlation-Id: 3440a907-c173-4082-89d0-08df54780752
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|19092799006|1800799024|23010399003|366016|4143699003|11063799006|261009223027099003|22082099003|18002099003|56012099006|261022105027099003|261102123227099003|261021123027099003|261022075727099003|261026140227099003|261021121427099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	B3Nm8S7yn5Xjw/XUH5EuKqo0uedpZaqlVAr/biLB4pecagSGt/hf1kYotmpeIp1FQSuXMgB1Cr76MTUgEwG03Ab0DpxCTIfdJMN1MESA1VcaNIYwyDoFGhJ00st5sbs7TZgraYdpSw9tZRHSdtaX/lbFBBy8X2xgEpOFSHZVw4ohysyIobG61ZXfj3Rw8IgqGB7otr4GxCy/UlEV71t6yWXFYsypiDbwJHsuhHc5EW18gMMyJjHh+qMgPmjrnRI+ZqyNFh1jOdicBOKU0PPgm95ZhdNInxZG/LdkQGj0vynIC5lKzwTJMvB4xr8YgR/FaMLSJZD0DOQB+CbTshy88/OaKQ2jJF0/bgt4USwRvhqsFhWoeGt3p9sUuU9+pwRvT+HZrWrUHQdWg73mXppVKAs+k9hUmpBu1PVB2zU8j6L+yNVzkRZeHZSHsY3L81gisn/yNnVBgJZF3UD/7BQWIyPoeWLfksa1WmCCktohdSvW44gJS/bDryFnqY2c+WMyxlAXzfjivPM5DR/oCSOMSurDP9u65lH1lRceabwMn6DEZuxzRtm5cB4/ENISchElMcL7et6XmGNmJev77MOdNSQR/l3/xUizJ4xiWP4p2FjqhP5yc/i9e4BBRamRzSy95gS8y7zx+/q/w9qDcdZAthvfKiDzD1WEicOAbCfy8As=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(19092799006)(1800799024)(23010399003)(366016)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(261022105027099003)(261102123227099003)(261021123027099003)(261022075727099003)(261026140227099003)(261021121427099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?yTJt6MF+KFNZOCnplF70dRTMyCPZBPMxvPGD0IbsWZhDGE56XKrLHGJom3Qe?=
 =?us-ascii?Q?MgFe1lsl3qz1t4eeFfZC7x6f3mtM5ZEWsJLen56CnBN77tnRta6r3NxviW7I?=
 =?us-ascii?Q?G569ql9+u8xa0b4X+4qXlJvonZRMJpC8FW7iPNk9tX7KhEd+t/9YNq/5Nuzt?=
 =?us-ascii?Q?uzXAoZmVmAW/CuY7loat4DblyRRxsOsDzQJBB2X0Y5LhcJKjPmdfUFlZb2v3?=
 =?us-ascii?Q?wwer5UDWbU19DyolrB1lI3uOBAdxKRe0fsrVplm6hWKUMzU0ZhRXT4eWy+cC?=
 =?us-ascii?Q?br5XJwrnUmK/o8QPadaDkZGga2W7aG5/jrL4fasg1eFET/8DbuMG+3YW8i7h?=
 =?us-ascii?Q?6aRWyl33TRJTtI0QZI+2yOvZgsWis5RJJH0F3483uJ/q0TCbPcei8e7K/LEM?=
 =?us-ascii?Q?KOQmSx4jiDOhxP38INNmmzrbB9gWk1ygMVCr4BiArvg0qY37ObGMkNrY4zgI?=
 =?us-ascii?Q?ix5UuCZdaq+otQbR2ylnQexZwi4RHoByRstYGNbUyIN9XPoyNqHUo3T5U/r6?=
 =?us-ascii?Q?UA5ckQH5RTNuJFyGIvZopbRpRB0ZUvMC5NUnpp50kz3M7KDiwZbUeaxsBmCp?=
 =?us-ascii?Q?6EAFaINkV/GLrmR5fNBmqerVwlm1FI16ooZW8a4XFEjCuCiSLL/1TiyBvvAV?=
 =?us-ascii?Q?b27hNR6LT5klCuNY2I8DfAtTeJX8gUhE7iOMosjjreJxXEhcBQkeuDvGv8GE?=
 =?us-ascii?Q?3Fu9ojQMaBGCYraHow//7EcHhKevKViCzGgPgwGDvJss24I3eg4blsm5ycde?=
 =?us-ascii?Q?wurRoa/x+AIhrTK1/lTEyBCrTNFHEFvike8n3E7vAzeQ2yxYtbD6d+qFNTEu?=
 =?us-ascii?Q?DzED/CMfmKk5sXaxBUmSnWuIGUzwyBrSR7AnN0i6KdEg6wilwHfUPIsiPf1m?=
 =?us-ascii?Q?ZclM5/6UjYhRFbQ2DdP5FL7aAAHhjJNb3izmHQPg1k805jNdP5qHndqBqaN+?=
 =?us-ascii?Q?RwmTSZW6uhWTYCYgAciNj6lEeJZJbAJxHnmEGDCPU1QtOd4iSmraPpaabtV+?=
 =?us-ascii?Q?NPQ7czXNFP1PxmGqYZx0Bl5CR7fACbGmMjyNoigH39V6bM1HfH8BKR3uQ6gA?=
 =?us-ascii?Q?NFap2W1CAwh7oXJXh+Vn5VXhqQqC/W9DDV6CMxLBlXETSWyk7HvNqi9uaO9M?=
 =?us-ascii?Q?Auw6VXzW5zoFtKkpvlGVG88U9bKpM6Zb6nzUnM9fFBsDFn1Lntrmua2nWpjf?=
 =?us-ascii?Q?psFcFVHN7/JIs+5xDhiTUt+K/dURWpZSTFxaJokdeTN+PZ2d79jAFWt/YbGy?=
 =?us-ascii?Q?XkYZor38bav1YjPyWc+xS0v7TzXCHGvaVaR3vi4A49yfvMyjXHEbYGkSFdD6?=
 =?us-ascii?Q?JkwIPlmx69DeOnFeOFmc3biCRJBDafSxS94+Ng9wuJpthE+UfCd88rq2KjY+?=
 =?us-ascii?Q?xxbucI2vxZOby/PaH8UlTolMRLebkIhATQb2bvEgID+SHYNwy1tv4XYMGFdt?=
 =?us-ascii?Q?tbqpz01M1LqxpigBNo1iVZZkDcf98kJsG4UJHJpY19ZmTAqflNgYNq5XTRTD?=
 =?us-ascii?Q?6IDBR3wBw/AUqdsOE7pSWZtQgHRl7RB+RPK2iijKqWKDzhIA7yTpTnZplD12?=
 =?us-ascii?Q?e1Dz2X/tLfFHOJ1bCfZaxaRUkxJ8zbXChZ4t0o3Hnut6WcxQgPzZbBcbDsJJ?=
 =?us-ascii?Q?gpg0/rxzfaC5XNr+7/0+YOI1fA5dJsNrNU7sn8bgwdewW+B/znbGQKghp3FF?=
 =?us-ascii?Q?borSsHyJ4h2qoFhfKuXIUOGSRY5zY9LNxY1jCbUHIk7mP/ojVJIAXZ8zmg22?=
 =?us-ascii?Q?kwm1+UU/TBkSq7LkKknZmTXm2nIIVJYgRhfwq24tajh+6xuTNIOd?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3440a907-c173-4082-89d0-08df54780752
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:37:40.8143
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Yz02ZoFqWtxRfD1r2O6+5z0ad3yxDT0dcmbCHR1uwFLVJ5Nw1gMamPlBK7J8Nxn8AdLRO5TQVxsP+K6SG3ADsE6wqpw6fZOPmpfnmpYOb53rpH7r7VGqxJHR+tZLuiR6
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10974

On Mon, Dec 07, 2026 at 03:26:52PM +0100, Roland Hieber wrote:
> Engicam i.Core MX6 SoMs are available with 256 MiB up to 2 GiB of RAM.
> Set the size of the memory node to the safe minimum value for successful
> boot. The actual size of available memory can be detected and fixed up
> by the boot loader, but configuring a larger size than available will
> probably lead to issues due to memory aliasing.

what' exact issue? boot loader should fix it before kernel running?

Frank

>
> Suggested-by: Ahmad Fatoum <a.fatoum@pengutronix.de>
> Signed-off-by: Roland Hieber <rhi@pengutronix.de>
> ---
>  arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi
> index 104b4c897c53a0af02bf733605001d883f7fe9cc..6234ed9786935d4ceb0e98f02b5c90dff9aa73e9 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi
> +++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi
> @@ -11,7 +11,7 @@
>  / {
>  	memory@10000000 {
>  		device_type = "memory";
> -		reg = <0x10000000 0x80000000>;
> +		reg = <0x10000000 0x10000000>; /* 256 MiB */
>  	};
>
>  	chosen {
>
> --
> 2.47.3
>
>
