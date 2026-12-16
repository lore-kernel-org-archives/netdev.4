Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.208
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424522;
	b=GgYF5Q7tgIKxT41J8PXSbg155D5YRd71+OMB3oMLhl3yA0SiP+4YQDmHNjsvX9vbdtz7
	 dqPAhB7eRjGjR9Ibv8A43QSIvdHHu5zTJI3ceumjH8Vy/MJpCGUyhrXNYjMI/oj4jMWW8
	 hQrDx9V/q24w3SMJTeTVaz4ArZAQRrrvTgXEiBck26Zs5IrH5FHXN5VyAwDyEg6s3jWx4
	 Wi0Bz3ufpSYoCnDoem/AHrcU6RSc7x26Jgj1vRxROFsufNfC/qqky7XvOkdbS1zkbTMhb
	 30XDf4m1JuaN0Ov5EFSW8MtiWIEHf+UOaMajF1Rz4L18OWvmjPpsmlt++LnZXTGmDmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424522;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ysr7THJKzC+tD/su6OnaA5ibJyKu+pHH0w45vDWVkAY=;
	b=YoPl6KJuFtQYQsPdcgWbSqn/UMj27TlPOCTJ3LkrwhkNRsssPVmtu0IjnBRRRS+D+hTX
	 B75+mjwqa1GLWamZ28jOyKrWnufxmIrz8t3YDX6gIjsyWz9VOnOk+BSJeRfXBBLNVQQ8W
	 UA9ELf9sM3UwEuaEUz1rMm5z3ABJb6MwuiO3mOokMvyjITsklAluOmiA6SOpZ3VUKC6YA
	 T8YTmXwjvW+1j6fBAeGXjzl3tLODMLtiCNKaGQuWQBlfDdF3SaTO3AXc7LyGZ6WwyOqop
	 zr7TH9X3MgWiZB6kadJOK66eIZa88LbpuYF6awJncYRd1MtAdagpn1wDdCWeoj9D3jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ryFR6eJM;
	arc=none smtp.remote-ip=91.218.175.208
Received: from mta0.migadu.com (out-208.mta0.migadu.com [91.218.175.208])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81858606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81858606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ryFR6eJM
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=x5UAORuAgJ03bHeeEjmem+57t8sDWecI8j1E0KQuUog=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797424519; v=1; x=1798029319;
 b=ryFR6eJMetSWEKU9cghmcg6F7ISOKvQdcvdQ65o0b0v0pNUqr0E/kBeeBRE5A1hfytLXO5Ca
 mlQt+3RDf2zyMoFDkifFz83IMYv/BFUTTkwv9eur0jP7kKJdvYnwxbXeW11MfZjGVOvi6TL3voA
 YXRKDDyq72tu5yCCiVVicsFw=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b6f3c1a6ede71b8d;
	Wed, 16 Dec 2026 12:35:17 +0000
X-Mizu-Trace-ID: b6f3c1a6ede71b8d
X-Migadu-Flow: FLOW_OUT
From: Chenguang Zhao <chenguang.zhao@linux.dev>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Cc: hmohsin@meta.com,
	p@1g4.org,
	jiri@resnulli.us,
	netdev@vger.kernel.org,
	Chenguang Zhao <zhaochenguang@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH net] net: shaper: reset the node leaves count when deleting a node shaper
Date: Wed, 16 Dec 2026 20:35:16 +0800
Message-Id: <20261216123516.2392578-1-chenguang.zhao@linux.dev>
X-Mailer: git-send-email 2.25.1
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

From: Chenguang Zhao <zhaochenguang@kylinos.cn>

Deleting a node shaper re-parents its children before calling the
driver's delete op, but nothing on that path updates the node's
leaves count. If the delete then fails, the node is left behind
childless with a stale count. Later set and group operations start
from the stored shaper and keep the stale count alive, so the usual
leaves cleanup never reclaims the node, and deleting it again sends
the driver a group() call with no leaves.

Zero the count once the children have been re-parented, so the
leftover node stays consistent with its empty children list, as the
recursive parent cleanup in __net_shaper_delete() already does.

Fixes: bf230c497d31 ("net-shapers: implement delete support for NODE scope shaper")
Cc: stable@vger.kernel.org
Signed-off-by: Chenguang Zhao <zhaochenguang@kylinos.cn>
---

This issue was caught by the Sashiko AI review while it was looking
at my netdevsim patch. That patch still needs another spin to address
a few remaining comments, so I'm sending this core fix to net first,
on its own.

  https://lore.kernel.org/all/20261207082349.1017115-1-chenguang.zhao@linux.dev/
  https://lore.kernel.org/all/179686951767.3148.9460371893455684572@kernel.org/

 net/shaper/shaper.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/shaper/shaper.c b/net/shaper/shaper.c
index b65b356da16b..2da838d4a4b9 100644
--- a/net/shaper/shaper.c
+++ b/net/shaper/shaper.c
@@ -1229,6 +1229,8 @@ int net_shaper_nl_delete_doit(struct sk_buff *skb, struct genl_info *info)
 		ret = net_shaper_pre_del_node(binding, shaper, info->extack);
 		if (ret)
 			return ret;
+
+		shaper->leaves = 0;
 	}
 
 	return __net_shaper_delete(binding, shaper, info->extack);
-- 
2.25.1

