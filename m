Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796218773;
	b=kdRa/q4SpY0jmRkGaluIudw+RAc8T7WxLt6rnf/1YHBELGnmWMJ/g5s52dGLQo4dWCr3
	 SvpiVmdoFl0FOzH7GeQrZLDVX4PZsQ8scY+rCewq0TlnYKCoLG/ZJLXC3svfrpKbanIPv
	 D/s5YrT/5wHwlWpeg/DqKD4/2BpQpMkuMGnlGOuQg62amFy/ywloPuv9NztT/RV8XkEP3
	 5ljknAzjmzaI3JnQD3MtRxv8nyjWjJMUwalS/koRTerGlDi8ttdVSHC0/ip152g6/9mx3
	 4AFiEBfG2vWIedN8Iap/4QnNdhQCO5dSuYUWlFup1Qyb/3Xg5ycQgiH2RPtnaCX6EJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218773;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=so8DXFikM6zOE4vGkrz4D2zzDtnNSE5r/c6tcU4We8g=;
	b=Y15N3wailKN4P0+6vVvlQ3pj28jnL7jofqMZeuXEgvUe+K+t5XA5/0ikRLnCBbS6mhCo
	 DamOQ5b3423bVxiRciXEsBSgshEobQhu8aj62MuOKYku/MeNnbR/q2ZwBQ8uGhEM2nnut
	 3LeM1xQ7x/DYMRmjrEMye5M/98ahZQ/RAz1VI6WL+8udLm5DSu+NbYegXSlkLapbJkB94
	 0zbUtF0XbGBlMsrpTPlZWzycBkCYbiJt5UN8SV2V428/M2SolI3gdpbclqok4ain3srvy
	 FKoddY0gEkwrR/EIEeOcFju0VG4wvDaWCYTTunyksZUYz0HslfDceem1Yu18lcZaZTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qQRWFBVD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.56
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013056.outbound.protection.outlook.com [40.93.196.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29D49606A323;
	Wed,  2 Dec 2026 13:39:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29D49606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qQRWFBVD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=weWwBMcHZ/H5AX2nJX8Yu1vImEr6EXkkNdo8bzYJ4DovkEjbF+9pxacc0Dt/AynKyP9sm3Iy1hJukI7qzm2dw4oY6A34E+giMRfnMFGNTFhx3WadGLyobQv6Lmz+PCHn4DJhl9v2uA6Ju50U7AGMGpc324/HVhADswoYoG6gidDbwsm1SgE1iJnqjUIP+dsezQWbUvg3RQ9zr+Hbs+pY45c+FUm/F3obwuNKTKKWGjFS6i85tpoPf2S85K2s9b8uKCvT2gMCaLkvX1cUXdylPfXJUzK01+QZ7UiSVGywTjLAvpKBgIZ3EERcgTM+KO5VrwgBBgRQxJpROrrxNST7aQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=so8DXFikM6zOE4vGkrz4D2zzDtnNSE5r/c6tcU4We8g=;
 b=kZOz15+vlpkocJnBdzORFHmkaaP5RFLU/HqmliFDhoTOTJFXiMRcQLuAJd6+set/P7WzyAwVgHq0xylgGEP/v84z71XNdfuyaijwnGjlEknejWlxEfGJ2hv6r4oL+srdfGHOxOfi1+ALio2WtizRtEs1uX96ZQ3k92kl0vLILNovgAH+Ju51Vkn1khUqfQHpJIwtxLnMas8LBFrNqUyzHFOsmqA+29qsovNcez6DZJ/3UofngoGZX6MzeE9iVttLHLl1PrKJSCU9FlUAjlf/d5lLj25OPcz7WpT1eJiHuyIKvO/JWFVtQyd0KqRSbud9bRxiTrH/YYpS2Ht6HHSNbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=so8DXFikM6zOE4vGkrz4D2zzDtnNSE5r/c6tcU4We8g=;
 b=qQRWFBVDfvBK39uBGpXP+4VHrOaVn6tCg/hreoysotKLGgWFafVggCUvVVTMzjImWjAo1ZNyGS3iJ2nY6atdrRNVziKn6HCKF3crmO/qItjXb74ydBoPeSxCt6Fw450x+ECaFY/fhqZ5TBqzX0/aAPJ4ZsGeZk3Qb4XFLbCn89y3KGUKOhsO8LOqc2nXJj5YT9NJHYia4cpS8ZXB+FF+6v4qErS/9bJK/e1KAHn3w1jYrqjQ61BcRlfNDG8Z1L/S97fTkRTktFFrieevzAkR+OuM8w7fpz4HHu8Y9kax2vBrEoNwStPmYxAP2VchyiIt520qqQW8PzamD+m7qoEVFg==
Received: from MN0P221CA0030.NAMP221.PROD.OUTLOOK.COM (2603:10b6:208:52a::13)
 by BY5PR12MB4147.namprd12.prod.outlook.com (2603:10b6:a03:205::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 13:39:28 +0000
Received: from BN3PEPF0000B36F.namprd21.prod.outlook.com
 (2603:10b6:208:52a:cafe::8d) by MN0P221CA0030.outlook.office365.com
 (2603:10b6:208:52a::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 13:39:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN3PEPF0000B36F.mail.protection.outlook.com (10.167.243.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Wed, 2 Dec 2026 13:39:27 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 05:39:06 -0800
Received: from c-237-113-240-247.mtl.labs.mlnx (10.126.230.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 05:39:02 -0800
From: Cosmin Ratiu <cratiu@nvidia.com>
To: <netdev@vger.kernel.org>
CC: Jiri Pirko <jiri@resnulli.us>, "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, "Simon
 Horman" <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
	<skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, "Tariq
 Toukan" <tariqt@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>, Carolina
 Jubran <cjubran@nvidia.com>, Dmytro Linkin <dlinkin@nvidia.com>, Vlad Buslov
	<vladbu@nvidia.com>, <linux-doc@vger.kernel.org>
Subject: [PATCH net 0/2] devlink: Shared devlink locking fixes
Date: Wed, 2 Dec 2026 15:38:36 +0200
Message-ID: <20261202133838.834971-1-cratiu@nvidia.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail202.nvidia.com (10.129.68.7) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF0000B36F:EE_|BY5PR12MB4147:EE_
X-MS-Office365-Filtering-Correlation-Id: ad99815f-c751-4a58-ad44-08df5079af7c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|7416014|18002099003|10067099003|56012099006|261026140227099003|261028144727099003|261026121527099003|261022075727099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info:
	CD5qeUcHWNGSpz/Hgy0JNs/RHHA8mm/vu7n+hzk6Ii+ERSeMsxZo3oQV8ijaZQFGjdNTCClrxpbgH6nvpIpriPgP011xFW7Aq6x546/hluh8jxyLSK2eWibkoz/m3H+Sdm3NqCfRm6TBjEbsRKD+bf93unPjji2G/dlocD8uEBsoYbF5tBTjxNe3OHmJhwp5y25BBpub12zQdogexNgsdDye8V3EoQnEZpDXeUWIoCHoKarsQnQhg0glOFG8Hm+XpWKGPqrkQR9YyqDcXpGVlJuHyRYYNMsdf303aV+f4Wgm2Urn0j/VxyAIqTWVQ4tVuUXKEr1PchmC2XN7OxXscRqk1uq3tIDcQeTfyN8c8N6Vv99FyOCSZIVJBrG9evL7xrYzfe8tRcGLPlsLmtSiqRdbbN9znn0KA/OdzbgW2/bvHxu9E+pEEPP/0lve82f1cjqHmqgmGPD5dGXbR0h7aUOg4E9ZkWQ3oV2H4P35+1tSc0/Y8CjRC+ZoBBE4JVzh7pxW3fTAOWXHc66Gshmt8tM4601qTsxO+G8ksl4izHCQgBbFGUifQss3aDqBziLSI30kFp0xFaXLk082kDW6Ty8yK0ClSPNJcNZmT84FYKlfLVhzsxVO9DbbVQlESTIA+85oi/dc8vkxZYggo7NW3/NwKiv/KfAP2Yahs3wV2EkNT2SWNPSLd/B/zdRYRnhzyZNjPbDk19iaxMSck62vXA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(7416014)(18002099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(261022075727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	HFM9vb+NQ1I2Rqykp4t2kwgh5NYHdSGg2sMK+C8CH0cUQtaYeLw90769TbFtgFbEiyanDOhHy8nWS3RjM+228nZ3MEciJJuJ4pe0zolfbameCGzaLLMNEPRusyBFnpTojZ6vNcrIMrFjglR5imGP29BZlHiIBb/7jKYEnr8p2py21wBuFbAWaJw5IbrIqU6CtnGq0Smt8P3LQPTWfJXP8cl2hXap8kLW0V2fvYCmiHajA94gU3PvCZoCm406L1ga9lKuIYl3GeVSSW5GNeYThobEQCrLHaR5hBJb4sDfxAdD88me9k1cmHEVV+wTjpoAnrI/lQeKAzMJE+jWA9vvXzJDYCLEPKEgcQjq8Za7vAaOvSbdV/EGPp0mFRy2H6Wm4B3QjapB8aiSBYbZwv8Ig0X8KlSvSQJyyAcw4bmJMSHffabAW+ExIxsGPBel8Dy1
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 13:39:27.4172
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ad99815f-c751-4a58-ad44-08df5079af7c
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF0000B36F.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4147

This patch pair fixes a design flaw in the cross device rate scheduling
([1]) which resulted in a bug on mlx5.
One patch fixes the code, the other one the devlink shd documentation.

[1] https://lore.kernel.org/netdev/20260701073254.754518-1-tariqt@nvidia.com/

Cosmin Ratiu (2):
  devlink: Lock the shared instance directly for cross-device rates
  devlink: Restore parent -> nested instance locking order

 .../networking/devlink/devlink-shared.rst     |  7 ++-
 Documentation/networking/devlink/index.rst    | 11 +++-
 include/net/devlink.h                         |  7 ++-
 net/devlink/core.c                            | 61 +++++++++++++------
 net/devlink/devl_internal.h                   | 11 ++--
 net/devlink/rate.c                            | 53 +++++++++-------
 net/devlink/sh_dev.c                          |  2 +
 7 files changed, 103 insertions(+), 49 deletions(-)

-- 
2.53.0

