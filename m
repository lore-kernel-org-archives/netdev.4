Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291440;
	b=taEm93FprERgyArSBNE0s8xQfXkDYRViT7QW8rq7VA6mkOSB8mQexwxr+iXLYqcAxdL1
	 WdWhzFm/AkzdZ2Hgm4dBpNb6LTBH2qJjyZMu5/yyEvdtN+x6qZgddrTvRRGMMbOpSLHML
	 iB4O5ne0N9WcW00orWcJAxEGog1j9INPrzz0cmrpHYEjO6tjwWt7RCwZ+SXIsgfqCVZaU
	 H6scX+k+hAXa8ELMCooBV7YoZTcjl0zJkutyYQpOqkY6aq7UHufMdtOwcw8LSprA1+KBV
	 EuEW7em9TQxzEMTwFvuAzLynvP6A7JHFJwQaP5oGtLw7NTUmqBuv3foy/nSC0hVWzCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291440;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=T3zcfthKpneTEvt04zJUsTUmposb91wViaitJjkNZBo=;
	b=T4EQIQyJN+cD/c0Q175f+ryysuSEmnj825SfqudpVHXTSojurfSHyMU73Bp3+LLUjwgh
	 gvv/U24WIvAk3Gxr3ukwrs4ei3WFFoKkZ9ap1ZmGgiKn8HbJwjSnLslA55K5qpvf90CR2
	 IFj0l4xBm4o9PMBrt3hC2eW8IqW6lS1B1bH19vaKKqgwe2V4vfH+yxMUD20ECFhm77Ihb
	 W+ltsg4uB88b1+IoFEQhuWafzYbf9Ms+HXX24oia0h2lAN1LEUiQ1UyqLOqQnxJVVcVrh
	 LADkNo01o/mC9SgOFWKOH3dnGgXTRgsMefg0QWZfToSy3mi3ZALiEVuwbeBy7xPS/yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=U3Gz+qaU;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5DFB606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 09:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5DFB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=U3Gz+qaU
Received: from LSSP.. (unknown [IPV6:2001:da8:7001:22:d8a2:ebe0:d6ad:f2c8])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56f783f4c;
	Thu, 3 Dec 2026 17:50:32 +0800 (GMT+08:00)
From: Guanxin Li <202635561@mail.sdu.edu.cn>
To: netdev-bot+sinfo@kernel.org
Cc: sgoutham@marvell.com,
	rkannoth@marvell.com,
	gakula@marvell.com,
	sbhatt@marvell.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	george.cherian@marvell.com,
	jerinj@marvell.com,
	netdev@vger.kernel.org
Subject: Re: [PATCH] octeontx2-af: Fix partial NPA health reporter cleanup
Date: Thu,  3 Dec 2026 17:50:30 +0800
Message-ID: <20261203095030.21775-1-202635561@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa23b50114b03a1kunm0fe613095c52ce
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSEtIVkMZHktKTRlJTktMGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJS0tKQR8aQ0FMS0tKQUlJQR9DGklBHhkeS0EfTRofQR1JGE
	NZV1kWGg8SFR0UWUFZT0tIVUpLSUhOQ0NVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=U3Gz+qaUHfKr7APf1CNHodGehHgTeV7HOdckn03rbaZK6PSNk9TQOhCA9S/FpPmsYhWsiwNz48dccoV0cDW+dKeen3yb9wpiKOqhdYw1gdL39aPkdKvUM9/LVA/7H4cXUO0jW8Rjz7W8z4Q3uaT3KKfl/EauAe6KQMYOJNG0CXw=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=T3zcfthKpneTEvt04zJUsTUmposb91wViaitJjkNZBo=;
	h=date:mime-version:subject:message-id:from;

Hi,

The issue was found by the IMMI static analysis tool and confirmed
by manually reviewing the NPA health reporter initialization and
cleanup paths.

I did not reproduce the issue at runtime or test the patch on real
OcteonTX2 hardware.

Thanks,
Guanxin
