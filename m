Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798268028;
	b=ii7NADlHiU9oA6fGet6h4+A/5nEFySmgJuhxO2itetdpOpLTRLl12LqKIxyKgDoh0Gq+
	 juHPbId+2ZLC+DsW10BW3sSiRon8FT5MB641LSlQ51UNpQDGeBIluTUQN2ZX/ldjJmozt
	 GmBGIKFxe59jgLPC1mBf6M8sJNAp0oyVC2r9JOR4RuKgq1PYit15VWEbJnbQJXRKqcEmw
	 iffvfRWk6HMDRskW/bDok2e6q2xOk1fmCRZN7eDlIDDMdBzKZZUCasSFvG8fZ9BmK1ySC
	 LBnKh/vuOep2an9Ky2B4Cx60uq5VKx3J7dSTz3rZNLP9eL2Bk8CkgQRcgKKbBiy5Q6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798268028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HuAT+5VL9JB80r6Xe+XxROJclqIePrpGyPeXzXE7Al4=;
	b=iKGWpNixMFU/0XhFpsFXR7ohnpSpIU4h/gRy8l7CTJ/+iS9NN68qKabqZsOd/6j8eRbf
	 hxaLtMJh+lWod8xnSNltkwLdpixPHYD9JBCoMB2wUcrdK6gnFLfQsYf+MMc1tTHNse8i3
	 Zwu3xhL1ofkP1A9YTa8DOhzGoV/p2N6WOvgIkEH3sdleDp1yHF5qW+tp/o8PhOD5NSYCD
	 1gCWR6F9YEyQSxibiuPwACuBbrD6O886MQDSlY1DnHN5oWdj/j+rH+N+doK+k6UT2RZ5N
	 qNncFGzrqrpTbw/ISvuDoYxXUgOJDd9HFnB5HBNs6+52lRx+F0mON0lH1UAsFx2ZYmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OmsLKDgK;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D31606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 06:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3D31606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OmsLKDgK
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3282db206d3so5044233eec.0
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 22:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798268027; x=1798872827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HuAT+5VL9JB80r6Xe+XxROJclqIePrpGyPeXzXE7Al4=;
        b=OmsLKDgKmvm+zLTNM/1NwqxmQK6FdLrhY5wZw7N/xfdliIQVgk5PJX3O5hBks7iMpq
         pjNvjbePNqjnIjmV6po/s7XwCHV3rfYfbRR9kuKZP3Jlb0Sx19Y92qZlgl4p+0/fPEvs
         /EH9W/sNaCvtCWXdogGGk5Fqkf2C4l7vjsqLfYTNbzwjNWeVK1dcqBkGgAz7j2dhJAAz
         rQgHnS52pIg3kpBz/WPb8tv1Ylsgj1Dg/9YRJbBnG29ZGk0TkQd16WR3//T8/lteXVzn
         mhGV5fv9awArsi0jBewgoKorUccD1f4xq2qxsZCND+bAwKmgPLehe3hYiJ+2muk+rJ6L
         N9Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798268027; x=1798872827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HuAT+5VL9JB80r6Xe+XxROJclqIePrpGyPeXzXE7Al4=;
        b=Hj5mjGaTm0HZabLyOUt0ggGeis+xi8friE32r4xgFvZ3ljdvN24OsN/+Q4ujf8nOgv
         85Bra1b6kYoBWY8fXoua5nMuajqlKDWCiiD2PcapV/JpqqbSKKvd/YwjELADSPf4rCjr
         7Ty9ADmLUNlw3FXM9GrO1hh2u77ygiYSK2YP71lYpQQh5W0l95gxtmW4XB9hZPZeKmrX
         oquSDGdLW2IsS5u3aGkynABis8pNGVUDzuhd6mrcazwhYR6eZHoDfcwdP/uTkPnO3PLV
         33BQ7l+TyaNV6DmapsUTe/wgCuym/EgAq2SMjsIWv+pMWIRM+/fk12V7lJFTabfcL+f+
         Cpjw==
X-Forwarded-Encrypted: i=1; AL+hErFSt4OxB9xNXk/SjkSYxckeLOCdsdDsg2s1JxGRU9c1Jpzma742bIfQn3oGiiA940IdQ/Ln5tc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVJfn201RqIrm6FTohBpixfscbFCW390bGkTxWlkuuxT75tbbu
	w3LzRpN7NSPQhgueZ0GcsGaymxTqFkTMUpwLRjabrgkZld1bN10gXWWZ
X-Gm-Gg: AZFdTZfxFoAzj0hy9Yw4GRj4QLdL1xn1+Qi4JzTY7/wZcHN0xJVZYZeMQmKPczeqXw6
	7nWg7ZjhRbaq9MqRu02T7MCJme4HPT/4+hKBH2vK/xZqyNsPrrrzykAek9arzg+6wbWsjws0oqM
	YtQz4Zt7Sm3QiD+kEeTzVyvsqX1dWEH9sYoFAJ1xBTwCzfXZ6xXH6QGbEQAtfbgQIGj7XuypuQM
	/yxz2zRnI3FutTJl2chbEOaynZHi1/oAyYm+v4r8We92rdcR4M49pLUODH9tSsklkAB60t3w5bk
	dmaiHwEFPInNC436aWxvenDm4JtBw10xpf0cX7REDbP+D7XF2TVNgnoVBCQKZuTE7Y+K+KVwiQU
	IZP62y2qTlRmIuMPZtrrJ3+hV/NxvcVZOTRdAcQ7TkFbNv6ygcU6Xlx2mpI2QjGaB3XJ1MMZSBi
	bcU66shugBpDYSMskgvhtary1sxfps9XC0WvQJ9ZD+tgZzwCz/V8aTxqhW34IMSpybYcvdx8/1u
	oaJ7ezWUBc0s3RYwOMQmXQ/ezpRVwBcU9HD90QsIDJnriCfLZSP5SP5PFbWlKgPEi4Rl6+h0dUu
	SCvqDd2xszZsEgkYcjpAektUPGJi84xma+Gcbw5eqdv2kJY6dRQjs3jw9XG6gBqyGDb3AehhQNW
	aBrACLbYeuok=
X-Received: by 2002:a05:693c:2281:b0:376:5b99:a816 with SMTP id 5a478bee46e88-38b181ec751mr20662933eec.3.1798268026650;
        Fri, 25 Dec 2026 22:53:46 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm21737773eec.27.2026.12.25.22.53.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:53:46 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: maxime.chevallier@bootlin.com,
	netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	biao.huang@mediatek.com,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next] net: stmmac: mediatek: unwind bulk clocks on RMII clock failure
Date: Sat, 26 Dec 2026 06:53:42 +0000
Message-ID: <20261226065342.379750-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

mediatek_dwmac_clks_config() enables the bulk clocks before enabling
the optional internal RMII clock. If the latter fails, probe returns
the error directly and the runtime resume path only unwinds stmmac_clk
and pclk. The bulk clocks remain prepared and enabled in either case.

Disable and unprepare the bulk clocks before returning the RMII clock
error.

An AI coding assistant found this during code review. A local x86-64
QEMU kernel harness ran both versions of the callback with four or
five bulk clocks and a mock RMII clock registered with the common
clock framework. After injecting -EIO in RMII prepare or enable, a
successful retry and disable left each bulk clock with an enable
count of one before the fix and zero afterwards.

Build-tested the driver with W=1 on arm64. No MediaTek hardware tests
or kernel selftests were run.

Made with an AI coding assistant, reviewed by the submitter.

Fixes: 4fe3075fa699 ("stmmac: dwmac-mediatek: re-arrange clock setting")
Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-mediatek.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-mediatek.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-mediatek.c
index 859ec58730..e926a9c774 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-mediatek.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-mediatek.c
@@ -636,6 +636,7 @@ static int mediatek_dwmac_clks_config(void *priv, bool enabled)
 		ret = clk_prepare_enable(plat->rmii_internal_clk);
 		if (ret) {
 			dev_err(plat->dev, "failed to enable rmii internal clk, err = %d\n", ret);
+			clk_bulk_disable_unprepare(variant->num_clks, plat->clks);
 			return ret;
 		}
 	} else {
-- 
2.47.3

