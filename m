Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470024;
	b=drRrDBIBCvF9HWObpkWgmYNNbLmcoajCGt8V+v0Av3x5RQ21jw3jpHIk/eMO4BkoXz0S
	 Ar6uCeyHApZ3dqphrU68xXNj3Y2WKL7vO3TBDUV1hYvp5gyc/CN9cFLKgYLQHu81ZBQtw
	 eoce9LE4+mAIsBeFUG+ldEhaxMhkqmhgArIc7OFfJx/Rd/eS95oMRJeRI7VVDikv9vZOi
	 pCQwzsxvFY8sTVYfRp2nnFiCTP5OcIdJbNJApQ5dOS/Q7oMhwqNBo1kxAOAMSocsCfOpw
	 jlQe5PKSk7rozLmDCSe3HL+eTdDjP+XZgqidB2IUn0Y1H4oS/Kpxz2M2ws6lP14dgfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ufOKnyGRVCieYYiqqzZWpu0/MFo9OWohbAXs/TimXfw=;
	b=D2OF0gAHQScTXkaJZnfSxkzupVkZGCMb/e5aCwKBZu2DyP6BqVqIl5NFDkN5xco2VCI4
	 lTdvDJcGEAbVFTMcbFQ9Rmt/vynJJYbtrq8FkggYCT0t59P4WQn5HutvzwYOSi1PNC3Ja
	 1sh/33wCRCeX0uJqdIhfF58OOFIvxiDiQfLUbQtEF1NM+5yOJFKEuM8LG5B10wLWr2nts
	 +vK+2gH4RpLuxZUvHkGoyLcc19KopKIiZcmJe49AjRj5KYErQPl525Of/5sZGlDYmLlbF
	 Kt+Ulco4uc1k1Rozu5FptoBKBX6laMIKxQrtdt5lZuchQ6pBNe01hahlAa6ADLr8Xgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ67ppfB;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907C4606A320
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 01:13:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 907C4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ67ppfB
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f083477981so255415ad.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 17:13:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797470024; x=1798074824; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ufOKnyGRVCieYYiqqzZWpu0/MFo9OWohbAXs/TimXfw=;
        b=FZ67ppfBBXsk9GOD+OzenV96m5qgeWDuufYMSsaVubM2oJKspnN2JasLegfGlqYVhw
         MOgTzhR1CJD1xHhHllwkfTeelt1coCVEUB2PNh9mwHvWC1+u7gP7qhzEKr1gACs6ZOvv
         2BWxI5YxE0f94ahW4pjaVjW1E/cd8xOv0ymhRl1dI+S/0z7UC6x+f7YASrsd7larOXfd
         fsKtlgtLEckfVt3BRSZlpyItYFTNkWp82mQ2fWWls/Pek960xp0gjPHWFhssMUt8TfDc
         PuhfoTP9+dYxDskjigATk7lEjmzRhNL/GhKdiW//4LMQsJcuCyWj58sopxt5PvuqyGRV
         cOZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470024; x=1798074824;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ufOKnyGRVCieYYiqqzZWpu0/MFo9OWohbAXs/TimXfw=;
        b=TFP5GgT1uvu+SNw1OhCcj8shTBnfaV2Ew0jzdTSzSuIJZu2b3BsSvh+w9IsBE+uHGj
         ry/rNB0W1rqD64FSD9Vq7Rd8Bh2VFpuYllqtbJ6tGXy/saCmPkoB4SiG2Yvs9qNj5VS1
         h28Amv+6/zStJWh80pwbnJOWTyvMkvwiCObpW80rbXzvDVeMxrssEwNUMz4gFStZVja5
         +tE3OYtbutbTTwvkOxn+8JOkQUHmWrkuJg9xZPKEy5KNsdTTbf/U7RBzFivTeIGqr0Ke
         KoF1dRBzhD9aoc++36AM/sw372OTZ4/pbkYx72tCRIv3klFhi4VRVeu076wEPK0p01Yq
         88Ow==
X-Forwarded-Encrypted: i=1; AL+hErEeQCQuo1ArtzSzHE7TWupuxLNf/y3KJqoOoyt1quwIj7+N51D+SKJpmdp+AewuprteIywgdI4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHobi4cNvH9j+Zm+Jb593zzU+DL15qVPCakx8d08vP/sPWlTQ0+
	EbkovS0BC1o/7SOPyiDNwGVH6EYOf53fD9SGuC0gjWivgs1y50x7WqV3
X-Gm-Gg: AZFdTZdkzuAXSn44flWm6Tl7Cs4ATckGHWO9bEOUarXPgPHfDAxzsMGClX9VWCVMisG
	hclFlCQMApZrpeXkd9spB/D0r2b24UpRxQSxCZRboUGYb3DS9Hz8yNUWo2DTwzV9BX6gWNxI/k+
	QOuIWvv027C+t5L2y4YQdV3OP1Fb2JMpDhPuIx6vG5WezdI40hZJXYtCMaQ6g+U6CVW6ncq2sT5
	wsiai2ANrKIDulhOahtGZ8//iyoyhu/8FXIngXwvsFQVNpFSO+0Yx9sRmRvBFuV5OgGr6v4WFLA
	8BNhzfV+6aCVxdR918ERpg9YsRCEw1B9K0cPer1IlVkAC9+8QIAc137eodoc1MYvXBCbnN1f7bw
	ne/K+JQ8Wip3ObTN5BdgUgshs6UE2mOMKjFaaPbNOvOYmdeFZJGI8twnyximQ2ePWEjpjSsDi5E
	X9Dk5vghfZVVxRAOZ5+JdCn21DCJB4OAAXPuCieQxQZFM0xWQP73gz8TQlw912G7lKopEoMxYCn
	67kKRzNuSq2kGwAYcsSYiuAU3Uibo36yhvkhR9iIX2yQa76Qlg0rpoJMYAYZqAyfvsDyd54XzaG
	HSk9PcfTNC6pQ+IaHbP8kdKtSLuqk0+EbBBzkTKga4hxqiBHlRMySWViEzXc4Z4wXffZUzp++Za
	LHd+freg3Twvc9c9Aa2dzRiMKRbPfbyoNJXVhb6pNn6AKQg/D8/bMv4Ci
X-Received: by 2002:a17:90b:52cf:b0:3b8:adae:e1d2 with SMTP id 98e67ed59e1d1-3b970165039mr87647a91.4.1797470023891;
        Wed, 16 Dec 2026 17:13:43 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4c75sm15402698a91.9.2026.12.16.17.13.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:13:43 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net] sctp: ignore a late T1-cookie timer in COOKIE_WAIT
Date: Thu, 17 Dec 2026 10:13:28 +0900
Message-ID: <20261217011328.103012-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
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

A Stale Cookie ERROR received in COOKIE_ECHOED makes
sctp_sf_do_5_2_6_stale() stop the T1-cookie timer and move the
association back to COOKIE_WAIT. The timer is stopped with
timer_delete(), which does not wait for a callback that is already
running. If the timer has expired on another CPU and
sctp_generate_timeout_event() is waiting for the socket lock held by
the receive path, it gets the lock after the state change and runs the
state machine with SCTP_EVENT_TIMEOUT_T1_COOKIE in COOKIE_WAIT. The
state table has sctp_sf_bug() for that pair, so sctp_do_sm() calls
BUG() in timer softirq context:

  sctp: bug in state 1, event_type 2, event_id 1
  kernel BUG at net/sctp/sm_sideeffect.c:1260!

Apart from the unused TIMEOUT_NONE row, this is the only sctp_sf_bug()
entry left in the timeout table. A late T1-cookie timer is already
ignored in CLOSED and in every state after COOKIE_ECHOED, and a late
T1-init timer is ignored in COOKIE_ECHOED. Ignore a late T1-cookie
timer in COOKIE_WAIT as well.

This was found with the help of an AI coding assistant. I reproduced
the BUG() on unmodified x86_64 kernels in QEMU, with a reproducer that
I can share privately. With this patch applied the reproducer no
longer triggers it.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
 net/sctp/sm_statetable.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/sctp/sm_statetable.c b/net/sctp/sm_statetable.c
index 1816a4410..618b46274 100644
--- a/net/sctp/sm_statetable.c
+++ b/net/sctp/sm_statetable.c
@@ -781,7 +781,7 @@ other_event_table[SCTP_NUM_OTHER_TYPES][SCTP_STATE_NUM_STATES] = {
 	/* SCTP_STATE_CLOSED */ \
 	TYPE_SCTP_FUNC(sctp_sf_timer_ignore), \
 	/* SCTP_STATE_COOKIE_WAIT */ \
-	TYPE_SCTP_FUNC(sctp_sf_bug), \
+	TYPE_SCTP_FUNC(sctp_sf_timer_ignore), \
 	/* SCTP_STATE_COOKIE_ECHOED */ \
 	TYPE_SCTP_FUNC(sctp_sf_t1_cookie_timer_expire), \
 	/* SCTP_STATE_ESTABLISHED */ \
-- 
2.47.3

