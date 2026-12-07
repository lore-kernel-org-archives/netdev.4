Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796653635;
	b=KqKcqtU4mq/6Ed25eHwNdBBlk9i3KmFXQFYJrNfpKzkYFlHhQ/Ar/7DywWRtKYqlb9IU
	 WOWGr4FSKQzPnxHFF96VZj9XILlPG52/LskHtLyh0UTa4qOZd37Y6NDgOJzZbUoESrYH1
	 sA7Da1CLsYqe03FZ4NmwtWo21opuSvCta+VNLMDF+v1j57x+uEEWiSOUeCZsRsdW5bwC1
	 5q/hEZOuiaFhGH7wLYlyp35WRlwtRpFm+Rc7r9kfegV3xtCdq1x8UNngkgE6C4wAfXKSP
	 fvCcbHheswjQULH6N/LqXi/4pkUQrwocoN2yaHF39F3sPQXYkj8m/rxYEKh6GGiCmiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653635;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=hhPyq7cKij43reQiHPexqZvsbxyk9EWrhYXVNF0yXN0=;
	b=niVV5zVkh/tYYSJ2I7eBH763TUoY0NPpjxFo/TKp9Z+ny+Q35mt68FOEZhHQUwT+00A2
	 obb4LprSPXhthwsYub4UhjgGkUXVmxOiDAM3Ao+/20a/Cn/HWxf4PDbnZOFImrNKCr9Q3
	 gd97HXX860rufYHNsLenM5IjFkXgNf/cZRSzYJw9ihjyl8bcK8+kpnI3vwYj5kpNN0d/a
	 A8xcFgzUa15dzjK/uVoP+ezzhHwDyOqO9pwvVx3QS73Bj1hSJEprY3sYRqK3B5zXPH/7H
	 qNVAyE1Z8Kuvn3Q1voHradmF9oFk2P1efh5Zs2chzXek3yFdQFNRmYTSWmIq2IF1H/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FTWYsRz1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCA54606A32F;
	Mon,  7 Dec 2026 14:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCA54606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FTWYsRz1
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::ac])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 0E917201A8C;
	Mon, 07 Dec 2026 15:27:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796653622;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hhPyq7cKij43reQiHPexqZvsbxyk9EWrhYXVNF0yXN0=;
	b=FTWYsRz1JkD1u/1vKbiUrLnwmoMnIwrpTkxt9Do3iicjtMIE90XddkUhtQp4ctZnHNpwj4
	vuZDb4z/5KvkkkCmt62ycgtf78S6e89e/EkFTgbemrYHSvehN6b1OuL3oG4b3KpPHamE3c
	tJCMV8w+L9ShX3U8Hsbkskyg7f5AQwD0C+SLSF4H1M3c5qpJ/E857lfEeWUvu2cdhj2yf9
	IWzVnV6Rvcr2o7AMC1OHphoWy7IWkQ7LubXhDJPF3cwwG9+h1B0GgVD4/V5gUsVmumYAGZ
	TjFBpH2q3gdm298MHodQQF6CRzg/IXCD5Y9og8MhLzL1z75+PgfZF5YNIH5yuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796653622;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hhPyq7cKij43reQiHPexqZvsbxyk9EWrhYXVNF0yXN0=;
	b=RnCv/hLwpzHuq0adYgykSixYTe+fDtBgWYrNwxhmbBV3IKnczkDBL/EImemiYAHcUJBaR8
	N/otCax77q/9Yy8xg5TnRSo2ahMB1ww8QdtWJ8/cn16DXYpLoqqVpNkGlgYNqm8Sc3kzjl
	eYM8tCn2vKNLBacarAqoFNIXMIBMT5MDK4SvrNaSuTTW0lg9v+H/UO6duwTNjoDE0QR9NS
	VXit2tIUgtxAVXJbNu7cBYFw3jcnCW8Ncp5NnxieU7IB6jDe72yp1tUey8gm1+kGpldyrp
	3Fx2dkFErbWrsNWMeBO6DhPwroNHtR4ZJZFqniSjbuB4AoKxAg7AlrD+CZJwGg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796653622; a=rsa-sha256;
	cv=none;
	b=dyjG/IO8YtCDSO+mPveY3z9tdUZmHthVZ21/vquB0USRulL/FvMNoyISY+9KXlb+bEIyMp
	L0NGwEZOoqMv1I3wnUjM40EzR6KY0lCRg8Xky1eF3WjtL36QwKaZ2bhjdIflKNdV5OuZuz
	8RF0eRGoh2t+Uy0+MSW4Z/lBOyfmZAesHQ/9kVGR3zxEW83RlIOdeEQeQc1fvyMJ9kYrZo
	vXE88QguXocOs8g1x9VYoLqn5c/0H9GgivccjT0wGcEAqcFIiXAlU9x0+X8jGRkASBZS/B
	o0Rj7sqjaWCkL0rsxkErsVZTJbEs20YIO67NRBJ5dTQ+2ysF9cwHmDRjbHIewQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=rhi@pengutronix.de
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1059)
	id DC89A38116B; Mon, 07 Dec 2026 15:27:01 +0100 (CET)
From: Roland Hieber <rhi@pengutronix.de>
Date: Mon, 07 Dec 2026 15:26:52 +0100
Subject: [PATCH 2/2] ARM: dts: imx6qdl-icore: support SoMs with < 2 GiB of
 RAM
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-dts-imx6qdl-icore-v1-2-60c8aebe9891@pengutronix.de>
References: <20261207-dts-imx6qdl-icore-v1-0-60c8aebe9891@pengutronix.de>
In-Reply-To: <20261207-dts-imx6qdl-icore-v1-0-60c8aebe9891@pengutronix.de>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Richard Cochran <richardcochran@gmail.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org, 
 Roland Hieber <rhi@pengutronix.de>, Ahmad Fatoum <a.fatoum@pengutronix.de>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796653621; l=1055;
 i=rhi@pengutronix.de; s=20261207; h=from:subject:message-id;
 bh=r2n8IrWfIdVGRhl8N/OI/wcjlMMp25CtGdxgo+O0bZI=;
 b=0DBDlTEdphzEjgdsc0EVrWk7uxDvfzsh+X9ErJP9E5XK4IBcbBeVdQzK19hd9eVIOP5LVmn6I
 f6WGptyvOxhDJyVY1+RR6qtnIcL9iJKHbb3m5aJjVm440fp7zKtJQXU
X-Developer-Key: i=rhi@pengutronix.de; a=ed25519;
 pk=7hK3a66eGgF/KjGBASxtPv9fpQNKixAzvo4r/A2f64A=

Engicam i.Core MX6 SoMs are available with 256 MiB up to 2 GiB of RAM.
Set the size of the memory node to the safe minimum value for successful
boot. The actual size of available memory can be detected and fixed up
by the boot loader, but configuring a larger size than available will
probably lead to issues due to memory aliasing.

Suggested-by: Ahmad Fatoum <a.fatoum@pengutronix.de>
Signed-off-by: Roland Hieber <rhi@pengutronix.de>
---
 arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi
index 104b4c897c53a0af02bf733605001d883f7fe9cc..6234ed9786935d4ceb0e98f02b5c90dff9aa73e9 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-icore.dtsi
@@ -11,7 +11,7 @@
 / {
 	memory@10000000 {
 		device_type = "memory";
-		reg = <0x10000000 0x80000000>;
+		reg = <0x10000000 0x10000000>; /* 256 MiB */
 	};
 
 	chosen {

-- 
2.47.3

