Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559504;
	b=Y2UiZKjrWF4V4Ucu15o33SESzpZZrxLYIqeDJRey44dGmwZwz7DggN/7vgbA0B0R7g51
	 //ci/1z7P/1vX0j7C2o5BrrC77bwgUbQrFmLMOg7covValfdr/YifjzH1iAD6ihxXBG+/
	 3sE7spgQYdECPtx9/DnIhfpNDSfcGGI3426LbfKpHRY4p5GVJj9/063pjHBicGrnjLwuq
	 gOLgg0X/AjTw8Imxmen2QzXBRfl3vADccSwbqxSbrnWCL1ZozuqpfoM19btZyYC12LnhM
	 cySpyIcloSYKLachb8Qha11eHDeqGKhDkvuFgmRGB43UBeJtOtKJLOkBuWoKvtWtCYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559504;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=dEATVsZ00AEHcbmjZt6yZhsg36CUmSeCh1VKWuenxik=;
	b=3qzSd/o6L3N3yU1EEVbi7hI2gDnGk+CA3IeBnDRCBxW9pvzWTLB8yg721NKCjWLjJCsx
	 NsBspWfzbKTcx501psVOxwYPLU1jPR7qQ9ltJ3vfXu2a7XvFK7S1MgnVBQgjaaWsdhQ5S
	 NG4sDBQ98K6GHAnzPYenoUHK3PW9+Xl0idxAX1zbTLJuyLum262KhLOycouBTcpaAKAwv
	 3tBTkGAnY/sTfh4WDzc17DDRjtKN2dBXsx2j3TSd8hczCnm8Oh9vJKirIwswkTb36VyTF
	 /bpeWlWSh1F1fAqVAlTx3pbbJLfi1EVSusSvS6mqi6xB4jfUwePCJDJ/eGK7s0ioVhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=(null) smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (unknown [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 445E3606A685
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 445E3606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=tempfail smtp.mailfrom=kylinos.cn
X-UUID: 66feb72cfa8711f19a56ed5b684f684d-20261218
X-CTIC-Tags:
	HR_CC_CHARSET, HR_CC_CHARSET_NUM, HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME
	HR_CC_NO_NAME, HR_CHARSET, HR_CHARSET_NUM, HR_CTE_8B, HR_CTT_MISS
	HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_DIGIT_LEN, HR_FROM_NAME
	HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE
	HR_SJ_PHRASE_LEN, HR_SJ_PRE_RE, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NO_NAME, IP_TRUSTED, SRC_TRUSTED, SA_EXISTED, SN_EXISTED
	SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD
	CIE_GOOD_SPF, GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD
	ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:333bf7b3-a4d1-4814-9d9a-4a314e9cdbf0,IP:20,
	URL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:45
X-CID-INFO: VERSION:1.3.19,REQID:333bf7b3-a4d1-4814-9d9a-4a314e9cdbf0,IP:20,UR
	L:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:45
X-CID-META: VersionHash:7db8b62,CLOUDID:883bae8d44f2ea99150d56b408c663e1,BulkI
	D:261218100453B47UZM44,BulkQuantity:0,SF:17|19|66|78|81|82|83|102|127|153|
	850|865|898,TC:nil,Content:0|15|50|99,EDM:5,IP:-2,URL:0,File:nil,RT:nil,Bu
	lk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:
	0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 66feb72cfa8711f19a56ed5b684f684d-20261218
X-User: zhangminghui01@kylinos.cn
Received: from localhost.localdomain [(114.244.3.119)] by mailgw.kylinos.cn
	(envelope-from <zhangminghui01@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 634776170; Fri, 18 Dec 2026 10:04:48 +0800
From: Minghui Zhang <zhangminghui01@kylinos.cn>
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	=?UTF-8?q?Tim=20F=C3=BCchsel?= <t.fuechsel@gmx.de>,
	Lukas Prause <lukas.prause@ikt.uni-hannover.de>,
	Minghui Zhang <zhangminghui01@kylinos.cn>
Subject: Re: [PATCH net] tcp: roccet: do not grow cwnd when entering RTT probe
Date: Fri, 18 Dec 2026 10:04:36 +0800
Message-Id: <20261218020436.121993-1-zhangminghui01@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <179750059348.3303.11197821572807659898@kernel.org>
References: <20261217093819.667451-1-zhangminghui01@kylinos.cn> <179750059348.3303.11197821572807659898@kernel.org>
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

Hi,

This was found by Sashiko code review of the ROCCET series, not by
runtime testing. I have not seen any crash, warning, or kernel log, and
I do not have a reproducer.

The path is reachable: roccet_congestion_event() and
roccet_handle_recovery() can reduce cwnd to max(cwnd * beta / 1024, 2),
so cwnd can be below TCP_INIT_CWND. If no new min RTT is found for
5 seconds, the min RTT probe starts. probe_cwnd then becomes
max(cwnd / 2, TCP_INIT_CWND) or max(cwnd / 3, TCP_INIT_CWND), which is
10 for cwnd 2..9. curr_min_rtt is reset to U32_MAX at the same time, so
the new min RTT is sampled with a larger window. This can make the new
min RTT larger and srRTT smaller.

The fix caps probe_cwnd at the current cwnd. No other behavior changes.

Thanks,
Minghui
