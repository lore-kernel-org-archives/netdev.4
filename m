Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796554891;
	b=JoDvn2iJHzoD10WtlCsgww9BEfx1nEButXz0XqqLbYFeLj8B0ljRldlVWMqL3Q+C65GR
	 3woK+PIhSvJScM3540vXPCZwDGSDfBltcmYBOVp+SB56waFdErXIzpexp+A0d5krKk3eu
	 qlzOGAEKxqQ/+MCrJBLlf/BwGk0AUJGWg76v5MlTS1BT97Wg/SOj7qqqXarfUiWrqR5PG
	 otNT97YPMy/Zf22rwHJzoyiycRYhIg8kRN5x/1fyJtsyJovVe2UhFxxMCZdKHVEWbPJ4j
	 cSsO8j6/95MOhfsLTcaq/0rszi4LBsU8csSFXi3ig96ecPOXgeOsBwwHgH+JXpFfk9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796554891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=g8MBHPBtClHAv4EmD+8sVRuYqzpQdoObJYUljRoJciQ=;
	b=g65HQlbEsHYmc0HyYqaqWh0uUfp/1YcveaRQ9PttlZy3RWKa8hMkf/EpHebfEiYcjBlp
	 dbq7KfOfz7B4XYZ/s7JZXhpoZOMjP9U9qAchA76nC/G5MnrHAfshrSns23bRT6CZAC+Nm
	 cb0I6tAy+jZDPue/izlvymOdvcrXskCgQGn+boNIOKlX74gHmdDIOQFKIr8c0964Yl7j1
	 AMcSHTAJYWssS+mew63u+lE5kdBx68g+7qw7f4TDwUzwl3HlS5F7HDeiH3DiSNuTgk+bv
	 YnIRj63brfONk6sAq2PDbjB+EVqJevjc0HlGJ+N5nJKXHVTJ09FjoN2UdYZgnUACLkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yS7lggJE;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A68606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 11:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9A68606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yS7lggJE
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f03eeda984so13840375ad.2
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 03:01:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796554890; x=1797159690; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g8MBHPBtClHAv4EmD+8sVRuYqzpQdoObJYUljRoJciQ=;
        b=yS7lggJED0Zf11eICoxI5q6gfm2V0nLuk0cie3qUOurlWVgihUjb1CoKU1uX6Go8fh
         Wj70rc7CH+gXAV2DGtff/kodROg8wk4ESTfbrR3X9lrL3lvWbcAsbATtUxNsXvCNtZIo
         3qiiPF86koqGnWpgjnRaxa9pVU84IONoOWMElmGYAyUoVes34ZLfMOgNlHHMvzXOkP97
         1Fu6mZfAOj4DVl4iAl97pyoYUjJKx2/c5616XBPmY3gyjbunoPRHdiIdfK4KcBSA6Cg5
         kMRUZezVscKEIrZTPQ+W9kv3nG0cKGAMkRqFzoso/gEfBhPCQm/67QE98xPsh4jFIr0Z
         M1OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796554890; x=1797159690;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g8MBHPBtClHAv4EmD+8sVRuYqzpQdoObJYUljRoJciQ=;
        b=0HLsmL2yyPvY6TWxBxxBWsbZCqYqEcDbO3UOkVwS95wWqS0OA0oyElKaSS3ih8Ac6o
         QK6a3NEI14PgBQ/a/bV9kE+oGteD3/ZkOAXYuKayC9OhDPKavrXReVjI27pUu2ZIdtqU
         b0bScs1r76IaRrF7f4pBd4qM/leam+7MgCZgu3aSiinaYwZwbjhju3O/ps39xcxzCsS2
         WNxiap9zhXKdOo33BlOJ4H8eywlAV+o9Kqd1dQvu963xUOMwW3vajOCHHNGL06nQEI5G
         iPiiVNersrnTvO1jk/kVVwvCHS0f0b6OC2AHPWXYQaB9artHDsmn3/8ApqXBYR8Zw5wS
         iS4A==
X-Gm-Message-State: AB4q+uECM36wR1v46XBl3s5KpK4JmzjQsymPLLR314Iyri/YQGuHHkiR
	/NdATipzBOkKxAZkm02GxT/q43wbqzd8bL8AmCfzTZGjQP8g6Ny/HIJY09aerw==
X-Gm-Gg: AZFdTZeW7dIhO6Oo99nVBCCX5dVyJVe7iCWzRuXtLg79EieleltRis9uGloN6rnpz3Z
	EupFlRyCqX8i1eg77bc33RU5oroi/csOsdXFQVu5jYgacMbXxzTClywwSpHxjaQ/r1Bd6y8bGqj
	VcCf6pIf9Pov/UEl8PtzYxNzUIML3/VOEj/JrgNgcZjMfu/SJFBOoKeXS4BNhQZeT2I5uAiqc5v
	1/E7H3hTOONbr9ws7iz0ptmXmuc+pM8FOpKcThky+7IWIwQvNBy2/Dccdd68l4qiiBbjfCAnufs
	xqwCaqE5Bo+JXeXp0qzFq3PiLPvJl/Pr+AFsQ4SkostKxLldY8TGHUbnltEUeYPCY/+kPMF0kRC
	jie8x+soS8dxdsNKvQ1sxWGVm37EElAZX87BZCqBkh+ClSEHjJ5bItkzLkks+hxbTUi0II+K2fs
	AHBwd0eYfwzO4frL+IYsyUxxdw6aIdgd/DLiXCEHXNJI8eZerRva04ufyCanjw63FIxntzWXJN5
	Bhqwn3OvIdyeFm3drBs5/+kaUda8XoQirnq1NHrSNSzEVxxJXdVriADG7fw7dyhp5tZyLu9az/U
	SdaM5IkoFSeUS04eg1eaP3pcJriXwn+UraOY0Jl9A2xPd32CLinkEdhH2/bGY5Pekomw46Uqpnv
	X
X-Received: by 2002:a17:90b:5550:b0:3ab:e588:c275 with SMTP id 98e67ed59e1d1-3b5e061a0aemr6252038a91.20.1796554889953;
        Sun, 06 Dec 2026 03:01:29 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:76a0:d30::1d0:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc37998sm12326040a91.10.2026.12.06.03.01.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:01:29 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Jian Shen <shenjian15@huawei.com>,
	Jijie Shao <shaojijie@huawei.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Zhangfei Gao <zhangfei.gao@linaro.org>,
	Dongpo Li <lidongpo@hisilicon.com>
Subject: [PATCH net v2 0/4] net: hix5hd2_gmac: fix memory corruption across interface reopen
Date: Sun,  6 Dec 2026 19:00:28 +0800
Message-ID: <20261206110034.4094717-1-mmyangfl@gmail.com>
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

Found and verified on a Hi3716cv200 board, where received frames came up
as slab garbage after reopening interface.

The SG path problem is discovered and fixed by LLM but not hardware
verified - TX SG feature is only available on hisi-gmac-v2 while
Hi3716cv200 has v1.

v2:
 - linearize skb if too many frags
 - schedule NAPI once after reopening
v1: https://lore.kernel.org/r/20261126110310.344521-1-mmyangfl@gmail.com

David Yang (4):
  net: hix5hd2_gmac: unmap input TX buffers, not returned ones
  net: hix5hd2_gmac: linearize skb if too many frags
  net: hix5hd2_gmac: release TX SG buffers if using SG
  net: hix5hd2_gmac: keep TX/RX queues alive across a close

 drivers/net/ethernet/hisilicon/hix5hd2_gmac.c | 42 +++++++++++++++----
 1 file changed, 34 insertions(+), 8 deletions(-)

-- 
2.53.0

